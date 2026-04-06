import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping/categories/presentation/category_detail/bloc/category_detail_bloc.dart';
import 'package:shopping/categories/presentation/category_detail/bloc/category_detail_event.dart';
import 'package:shopping/categories/presentation/category_detail/bloc/category_detail_state.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  void initState() {
    super.initState();

    /// Load categories when page opens
    context.read<CategoryDetailBloc>().add(LoadedCategoryEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),

      body: BlocBuilder<CategoryDetailBloc, CategoryDetailState>(
        builder: (context, state) {
          if (state is CategoryLoaded) {
            if (state.category.isEmpty) {
              return const Center(child: Text("No Categories"));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.category.length,
              itemBuilder: (context, index) {
                final category = state.category[index];

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 12),

                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text(
                        category.id.toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),

                    title: Text(
                      category.category_name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),

                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: const Text("Delete Category"),
                              content: const Text(
                                "Are you sure you want to delete this category?",
                              ),

                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Text("Cancel"),
                                ),

                                TextButton(
                                  onPressed: () {
                                    context.read<CategoryDetailBloc>().add(
                                      DeleteCategoryEvent(category.id ?? 0),
                                    );

                                    Navigator.pop(context);
                                  },
                                  child: const Text("Delete"),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ),
                );
              },
            );
          }

          return const Center(child: Text("No Data"));
        },
      ),
    );
  }
}
